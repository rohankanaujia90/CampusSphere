/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:campussphere_server/src/generated/project_vacancy.dart'
    as _ih3q8lvb;
import 'package:campussphere_server/src/generated/roadmap_task.dart'
    as _isnse9oy;
import 'package:campussphere_server/src/generated/views/application_view.dart'
    as _iawx918h;
import 'package:campussphere_server/src/generated/views/career_track_info.dart'
    as _ig96yfio;
import 'package:campussphere_server/src/generated/views/feed_item.dart'
    as _ia81ennz;
import 'package:campussphere_server/src/generated/views/opportunity_view.dart'
    as _ip6bnhne;
import 'package:campussphere_server/src/generated/views/prep_plan.dart'
    as _i4dlck7b;
import 'package:campussphere_server/src/generated/views/vacancy_view.dart'
    as _i7whlu6x;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'application_status.dart' as _i2bp8qun;
import 'campus_exception.dart' as _ie2in7tm;
import 'collaboration_application.dart' as _iysys56i;
import 'evidence_source.dart' as _i2ue7zw9;
import 'opportunity.dart' as _i8ku4jdr;
import 'opportunity_type.dart' as _itdbh2xr;
import 'preparation_task.dart' as _injyp6g3;
import 'project.dart' as _ifiazq2p;
import 'project_bookmark.dart' as _ifg9w1by;
import 'project_comment.dart' as _ibr7hw6j;
import 'project_contribution.dart' as _i7o84ukw;
import 'project_like.dart' as _i0kq18dw;
import 'project_stage.dart' as _ipte9d19;
import 'project_vacancy.dart' as _ig1dz44r;
import 'roadmap_task.dart' as _ig68rw7y;
import 'saved_opportunity.dart' as _izwvxezl;
import 'student_profile.dart' as _iovtxv26;
import 'tracking_status.dart' as _id6ff1sp;
import 'vacancy_status.dart' as _ixmsapj4;
import 'views/application_view.dart' as _iakfndtv;
import 'views/career_assessment.dart' as _ijxqhved;
import 'views/career_track_info.dart' as _ilv7x5p9;
import 'views/category_assessment.dart' as _i2mq8mea;
import 'views/contribution_view.dart' as _i6k9xbru;
import 'views/contributor_view.dart' as _isx2v394;
import 'views/criterion_view.dart' as _ilysp8qi;
import 'views/feed_item.dart' as _ifw7j3j6;
import 'views/match_result.dart' as _igi3ggh8;
import 'views/opportunity_view.dart' as _i5kdbxnw;
import 'views/prep_plan.dart' as _isx5kdvo;
import 'views/profile_view.dart' as _ids39x4u;
import 'views/project_detail.dart' as _ilplxfsw;
import 'views/teammate_suggestion.dart' as _ig3br35i;
import 'views/vacancy_view.dart' as _ipjpqdff;
export 'application_status.dart';
export 'campus_exception.dart';
export 'collaboration_application.dart';
export 'evidence_source.dart';
export 'opportunity.dart';
export 'opportunity_type.dart';
export 'preparation_task.dart';
export 'project.dart';
export 'project_bookmark.dart';
export 'project_comment.dart';
export 'project_contribution.dart';
export 'project_like.dart';
export 'project_stage.dart';
export 'project_vacancy.dart';
export 'roadmap_task.dart';
export 'saved_opportunity.dart';
export 'student_profile.dart';
export 'tracking_status.dart';
export 'vacancy_status.dart';
export 'views/application_view.dart';
export 'views/career_assessment.dart';
export 'views/career_track_info.dart';
export 'views/category_assessment.dart';
export 'views/contribution_view.dart';
export 'views/contributor_view.dart';
export 'views/criterion_view.dart';
export 'views/feed_item.dart';
export 'views/match_result.dart';
export 'views/opportunity_view.dart';
export 'views/prep_plan.dart';
export 'views/profile_view.dart';
export 'views/project_detail.dart';
export 'views/teammate_suggestion.dart';
export 'views/vacancy_view.dart';

class Protocol extends _is.DatabaseSerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    _isp.TableDefinition(
      name: 'collaboration_application',
      dartName: 'CollaborationApplication',
      schema: 'public',
      module: 'campussphere',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'vacancyId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'applicantId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'message',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'portfolioUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ApplicationStatus',
          columnDefault: '\'pending\'',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'decidedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'collaboration_application_fk_0',
          columns: ['vacancyId'],
          referenceTable: 'project_vacancy',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'collaboration_application_fk_1',
          columns: ['applicantId'],
          referenceTable: 'student_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'collaboration_application_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'vacancyId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'applicantId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'opportunity',
      dartName: 'Opportunity',
      schema: 'public',
      module: 'campussphere',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'organizer',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'type',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:OpportunityType',
        ),
        _isp.ColumnDefinition(
          name: 'domains',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'eligibility',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'officialUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'registrationDeadline',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'submissionDeadline',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'mode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'teamSizeMin',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '1',
        ),
        _isp.ColumnDefinition(
          name: 'teamSizeMax',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '1',
        ),
        _isp.ColumnDefinition(
          name: 'requiredSkills',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'deliverables',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'isSample',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'preparation_task',
      dartName: 'PreparationTask',
      schema: 'public',
      module: 'campussphere',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'savedOpportunityId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'kind',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sortOrder',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'dueDate',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'completed',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'completedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'preparation_task_fk_0',
          columns: ['savedOpportunityId'],
          referenceTable: 'saved_opportunity',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'preparation_task_saved_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'savedOpportunityId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'project',
      dartName: 'Project',
      schema: 'public',
      module: 'campussphere',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'ownerId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'tagline',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'techStack',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'requiredSkills',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'stage',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ProjectStage',
        ),
        _isp.ColumnDefinition(
          name: 'teamSize',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '1',
        ),
        _isp.ColumnDefinition(
          name: 'weeklyCommitmentHours',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '5',
        ),
        _isp.ColumnDefinition(
          name: 'contributionTypes',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'repoUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'demoUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'coverStyle',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'likeCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'commentCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'isSample',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'project_fk_0',
          columns: ['ownerId'],
          referenceTable: 'student_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'project_owner_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ownerId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'project_bookmark',
      dartName: 'ProjectBookmark',
      schema: 'public',
      module: 'campussphere',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'projectId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'profileId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'project_bookmark_fk_0',
          columns: ['projectId'],
          referenceTable: 'project',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'project_bookmark_fk_1',
          columns: ['profileId'],
          referenceTable: 'student_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'project_bookmark_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'projectId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'profileId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'project_comment',
      dartName: 'ProjectComment',
      schema: 'public',
      module: 'campussphere',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'projectId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'profileId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'authorName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'text',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'project_comment_fk_0',
          columns: ['projectId'],
          referenceTable: 'project',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'project_comment_fk_1',
          columns: ['profileId'],
          referenceTable: 'student_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'project_comment_project_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'projectId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'project_contribution',
      dartName: 'ProjectContribution',
      schema: 'public',
      module: 'campussphere',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'projectId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'profileId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'skills',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'summary',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'summaryConfirmed',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'project_contribution_fk_0',
          columns: ['projectId'],
          referenceTable: 'project',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'project_contribution_fk_1',
          columns: ['profileId'],
          referenceTable: 'student_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'project_contribution_profile_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'profileId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'project_like',
      dartName: 'ProjectLike',
      schema: 'public',
      module: 'campussphere',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'projectId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'profileId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'project_like_fk_0',
          columns: ['projectId'],
          referenceTable: 'project',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'project_like_fk_1',
          columns: ['profileId'],
          referenceTable: 'student_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'project_like_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'projectId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'profileId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'project_vacancy',
      dartName: 'ProjectVacancy',
      schema: 'public',
      module: 'campussphere',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'projectId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'responsibilities',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'requiredSkills',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'niceToHaveSkills',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'hoursPerWeek',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '5',
        ),
        _isp.ColumnDefinition(
          name: 'durationWeeks',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '8',
        ),
        _isp.ColumnDefinition(
          name: 'openToLearners',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:VacancyStatus',
          columnDefault: '\'open\'',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'project_vacancy_fk_0',
          columns: ['projectId'],
          referenceTable: 'project',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'project_vacancy_project_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'projectId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'roadmap_task',
      dartName: 'RoadmapTask',
      schema: 'public',
      module: 'campussphere',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'profileId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'trackKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'categoryKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'criterionKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'detail',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'dayIndex',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'estimatedMinutes',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'kind',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'learn\'',
        ),
        _isp.ColumnDefinition(
          name: 'completed',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'completedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'roadmap_task_fk_0',
          columns: ['profileId'],
          referenceTable: 'student_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'roadmap_task_profile_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'profileId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'saved_opportunity',
      dartName: 'SavedOpportunity',
      schema: 'public',
      module: 'campussphere',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'profileId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'opportunityId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:TrackingStatus',
          columnDefault: '\'saved\'',
        ),
        _isp.ColumnDefinition(
          name: 'savedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'saved_opportunity_fk_0',
          columns: ['profileId'],
          referenceTable: 'student_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'saved_opportunity_fk_1',
          columns: ['opportunityId'],
          referenceTable: 'opportunity',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'saved_opportunity_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'profileId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'opportunityId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'student_profile',
      dartName: 'StudentProfile',
      schema: 'public',
      module: 'campussphere',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'fullName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'college',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'department',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'year',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'bio',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'\'',
        ),
        _isp.ColumnDefinition(
          name: 'skills',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'interests',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'careerGoal',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'weeklyHours',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '6',
        ),
        _isp.ColumnDefinition(
          name: 'githubUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'leetcodeUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'codechefUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'linkedinUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'linksConsent',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'isSample',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'student_profile_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'student_profile_auth_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    ..._iais.Protocol.targetTableDefinitions,
    ..._iacs.Protocol.targetTableDefinitions,
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static String? getClassNameFromObjectJson(dynamic data) {
    if (data is! Map) return null;
    final className = data['__className__'] as String?;
    return className;
  }

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;

    final dataClassName = getClassNameFromObjectJson(data);
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i2bp8qun.ApplicationStatus) {
      return _i2bp8qun.ApplicationStatus.fromJson(data) as T;
    }
    if (t == _ie2in7tm.CampusException) {
      return _ie2in7tm.CampusException.fromJson(data) as T;
    }
    if (t == _iysys56i.CollaborationApplication) {
      return _iysys56i.CollaborationApplication.fromJson(data) as T;
    }
    if (t == _i2ue7zw9.EvidenceSource) {
      return _i2ue7zw9.EvidenceSource.fromJson(data) as T;
    }
    if (t == _i8ku4jdr.Opportunity) {
      return _i8ku4jdr.Opportunity.fromJson(data) as T;
    }
    if (t == _itdbh2xr.OpportunityType) {
      return _itdbh2xr.OpportunityType.fromJson(data) as T;
    }
    if (t == _injyp6g3.PreparationTask) {
      return _injyp6g3.PreparationTask.fromJson(data) as T;
    }
    if (t == _ifiazq2p.Project) {
      return _ifiazq2p.Project.fromJson(data) as T;
    }
    if (t == _ifg9w1by.ProjectBookmark) {
      return _ifg9w1by.ProjectBookmark.fromJson(data) as T;
    }
    if (t == _ibr7hw6j.ProjectComment) {
      return _ibr7hw6j.ProjectComment.fromJson(data) as T;
    }
    if (t == _i7o84ukw.ProjectContribution) {
      return _i7o84ukw.ProjectContribution.fromJson(data) as T;
    }
    if (t == _i0kq18dw.ProjectLike) {
      return _i0kq18dw.ProjectLike.fromJson(data) as T;
    }
    if (t == _ipte9d19.ProjectStage) {
      return _ipte9d19.ProjectStage.fromJson(data) as T;
    }
    if (t == _ig1dz44r.ProjectVacancy) {
      return _ig1dz44r.ProjectVacancy.fromJson(data) as T;
    }
    if (t == _ig68rw7y.RoadmapTask) {
      return _ig68rw7y.RoadmapTask.fromJson(data) as T;
    }
    if (t == _izwvxezl.SavedOpportunity) {
      return _izwvxezl.SavedOpportunity.fromJson(data) as T;
    }
    if (t == _iovtxv26.StudentProfile) {
      return _iovtxv26.StudentProfile.fromJson(data) as T;
    }
    if (t == _id6ff1sp.TrackingStatus) {
      return _id6ff1sp.TrackingStatus.fromJson(data) as T;
    }
    if (t == _ixmsapj4.VacancyStatus) {
      return _ixmsapj4.VacancyStatus.fromJson(data) as T;
    }
    if (t == _iakfndtv.ApplicationView) {
      return _iakfndtv.ApplicationView.fromJson(data) as T;
    }
    if (t == _ijxqhved.CareerAssessment) {
      return _ijxqhved.CareerAssessment.fromJson(data) as T;
    }
    if (t == _ilv7x5p9.CareerTrackInfo) {
      return _ilv7x5p9.CareerTrackInfo.fromJson(data) as T;
    }
    if (t == _i2mq8mea.CategoryAssessment) {
      return _i2mq8mea.CategoryAssessment.fromJson(data) as T;
    }
    if (t == _i6k9xbru.ContributionView) {
      return _i6k9xbru.ContributionView.fromJson(data) as T;
    }
    if (t == _isx2v394.ContributorView) {
      return _isx2v394.ContributorView.fromJson(data) as T;
    }
    if (t == _ilysp8qi.CriterionView) {
      return _ilysp8qi.CriterionView.fromJson(data) as T;
    }
    if (t == _ifw7j3j6.FeedItem) {
      return _ifw7j3j6.FeedItem.fromJson(data) as T;
    }
    if (t == _igi3ggh8.MatchResult) {
      return _igi3ggh8.MatchResult.fromJson(data) as T;
    }
    if (t == _i5kdbxnw.OpportunityView) {
      return _i5kdbxnw.OpportunityView.fromJson(data) as T;
    }
    if (t == _isx5kdvo.PrepPlan) {
      return _isx5kdvo.PrepPlan.fromJson(data) as T;
    }
    if (t == _ids39x4u.ProfileView) {
      return _ids39x4u.ProfileView.fromJson(data) as T;
    }
    if (t == _ilplxfsw.ProjectDetail) {
      return _ilplxfsw.ProjectDetail.fromJson(data) as T;
    }
    if (t == _ig3br35i.TeammateSuggestion) {
      return _ig3br35i.TeammateSuggestion.fromJson(data) as T;
    }
    if (t == _ipjpqdff.VacancyView) {
      return _ipjpqdff.VacancyView.fromJson(data) as T;
    }
    if (t == _is.getType<_i2bp8qun.ApplicationStatus?>()) {
      return (data != null ? _i2bp8qun.ApplicationStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ie2in7tm.CampusException?>()) {
      return (data != null ? _ie2in7tm.CampusException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iysys56i.CollaborationApplication?>()) {
      return (data != null
              ? _iysys56i.CollaborationApplication.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i2ue7zw9.EvidenceSource?>()) {
      return (data != null ? _i2ue7zw9.EvidenceSource.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i8ku4jdr.Opportunity?>()) {
      return (data != null ? _i8ku4jdr.Opportunity.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_itdbh2xr.OpportunityType?>()) {
      return (data != null ? _itdbh2xr.OpportunityType.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_injyp6g3.PreparationTask?>()) {
      return (data != null ? _injyp6g3.PreparationTask.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ifiazq2p.Project?>()) {
      return (data != null ? _ifiazq2p.Project.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ifg9w1by.ProjectBookmark?>()) {
      return (data != null ? _ifg9w1by.ProjectBookmark.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ibr7hw6j.ProjectComment?>()) {
      return (data != null ? _ibr7hw6j.ProjectComment.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i7o84ukw.ProjectContribution?>()) {
      return (data != null
              ? _i7o84ukw.ProjectContribution.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i0kq18dw.ProjectLike?>()) {
      return (data != null ? _i0kq18dw.ProjectLike.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ipte9d19.ProjectStage?>()) {
      return (data != null ? _ipte9d19.ProjectStage.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ig1dz44r.ProjectVacancy?>()) {
      return (data != null ? _ig1dz44r.ProjectVacancy.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ig68rw7y.RoadmapTask?>()) {
      return (data != null ? _ig68rw7y.RoadmapTask.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izwvxezl.SavedOpportunity?>()) {
      return (data != null ? _izwvxezl.SavedOpportunity.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iovtxv26.StudentProfile?>()) {
      return (data != null ? _iovtxv26.StudentProfile.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_id6ff1sp.TrackingStatus?>()) {
      return (data != null ? _id6ff1sp.TrackingStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ixmsapj4.VacancyStatus?>()) {
      return (data != null ? _ixmsapj4.VacancyStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iakfndtv.ApplicationView?>()) {
      return (data != null ? _iakfndtv.ApplicationView.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ijxqhved.CareerAssessment?>()) {
      return (data != null ? _ijxqhved.CareerAssessment.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ilv7x5p9.CareerTrackInfo?>()) {
      return (data != null ? _ilv7x5p9.CareerTrackInfo.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i2mq8mea.CategoryAssessment?>()) {
      return (data != null ? _i2mq8mea.CategoryAssessment.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i6k9xbru.ContributionView?>()) {
      return (data != null ? _i6k9xbru.ContributionView.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_isx2v394.ContributorView?>()) {
      return (data != null ? _isx2v394.ContributorView.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ilysp8qi.CriterionView?>()) {
      return (data != null ? _ilysp8qi.CriterionView.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ifw7j3j6.FeedItem?>()) {
      return (data != null ? _ifw7j3j6.FeedItem.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_igi3ggh8.MatchResult?>()) {
      return (data != null ? _igi3ggh8.MatchResult.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i5kdbxnw.OpportunityView?>()) {
      return (data != null ? _i5kdbxnw.OpportunityView.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_isx5kdvo.PrepPlan?>()) {
      return (data != null ? _isx5kdvo.PrepPlan.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ids39x4u.ProfileView?>()) {
      return (data != null ? _ids39x4u.ProfileView.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ilplxfsw.ProjectDetail?>()) {
      return (data != null ? _ilplxfsw.ProjectDetail.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ig3br35i.TeammateSuggestion?>()) {
      return (data != null ? _ig3br35i.TeammateSuggestion.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ipjpqdff.VacancyView?>()) {
      return (data != null ? _ipjpqdff.VacancyView.fromJson(data) : null) as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i2mq8mea.CategoryAssessment>) {
      return (data as List)
              .map((e) => deserialize<_i2mq8mea.CategoryAssessment>(e))
              .toList()
          as T;
    }
    if (t == List<_ifw7j3j6.FeedItem>) {
      return (data as List)
              .map((e) => deserialize<_ifw7j3j6.FeedItem>(e))
              .toList()
          as T;
    }
    if (t == List<_ilysp8qi.CriterionView>) {
      return (data as List)
              .map((e) => deserialize<_ilysp8qi.CriterionView>(e))
              .toList()
          as T;
    }
    if (t == List<_injyp6g3.PreparationTask>) {
      return (data as List)
              .map((e) => deserialize<_injyp6g3.PreparationTask>(e))
              .toList()
          as T;
    }
    if (t == List<_ig3br35i.TeammateSuggestion>) {
      return (data as List)
              .map((e) => deserialize<_ig3br35i.TeammateSuggestion>(e))
              .toList()
          as T;
    }
    if (t == List<_ifiazq2p.Project>) {
      return (data as List)
              .map((e) => deserialize<_ifiazq2p.Project>(e))
              .toList()
          as T;
    }
    if (t == List<_i6k9xbru.ContributionView>) {
      return (data as List)
              .map((e) => deserialize<_i6k9xbru.ContributionView>(e))
              .toList()
          as T;
    }
    if (t == List<_ipjpqdff.VacancyView>) {
      return (data as List)
              .map((e) => deserialize<_ipjpqdff.VacancyView>(e))
              .toList()
          as T;
    }
    if (t == List<_isx2v394.ContributorView>) {
      return (data as List)
              .map((e) => deserialize<_isx2v394.ContributorView>(e))
              .toList()
          as T;
    }
    if (t == List<_ibr7hw6j.ProjectComment>) {
      return (data as List)
              .map((e) => deserialize<_ibr7hw6j.ProjectComment>(e))
              .toList()
          as T;
    }
    if (t == List<_isnse9oy.RoadmapTask>) {
      return (data as List)
              .map((e) => deserialize<_isnse9oy.RoadmapTask>(e))
              .toList()
          as T;
    }
    if (t == List<_ip6bnhne.OpportunityView>) {
      return (data as List)
              .map((e) => deserialize<_ip6bnhne.OpportunityView>(e))
              .toList()
          as T;
    }
    if (t == List<_i4dlck7b.PrepPlan>) {
      return (data as List)
              .map((e) => deserialize<_i4dlck7b.PrepPlan>(e))
              .toList()
          as T;
    }
    if (t == List<_ig96yfio.CareerTrackInfo>) {
      return (data as List)
              .map((e) => deserialize<_ig96yfio.CareerTrackInfo>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_ia81ennz.FeedItem>) {
      return (data as List)
              .map((e) => deserialize<_ia81ennz.FeedItem>(e))
              .toList()
          as T;
    }
    if (t == List<_ih3q8lvb.ProjectVacancy>) {
      return (data as List)
              .map((e) => deserialize<_ih3q8lvb.ProjectVacancy>(e))
              .toList()
          as T;
    }
    if (t == List<_i7whlu6x.VacancyView>) {
      return (data as List)
              .map((e) => deserialize<_i7whlu6x.VacancyView>(e))
              .toList()
          as T;
    }
    if (t == List<_iawx918h.ApplicationView>) {
      return (data as List)
              .map((e) => deserialize<_iawx918h.ApplicationView>(e))
              .toList()
          as T;
    }
    try {
      return _iais.Protocol().deserialize<T>(data, t);
    } on _is.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _iacs.Protocol().deserialize<T>(data, t);
    } on _is.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _isp.Protocol().deserialize<T>(data, t);
    } on _is.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i2bp8qun.ApplicationStatus => 'ApplicationStatus',
      _ie2in7tm.CampusException => 'CampusException',
      _iysys56i.CollaborationApplication => 'CollaborationApplication',
      _i2ue7zw9.EvidenceSource => 'EvidenceSource',
      _i8ku4jdr.Opportunity => 'Opportunity',
      _itdbh2xr.OpportunityType => 'OpportunityType',
      _injyp6g3.PreparationTask => 'PreparationTask',
      _ifiazq2p.Project => 'Project',
      _ifg9w1by.ProjectBookmark => 'ProjectBookmark',
      _ibr7hw6j.ProjectComment => 'ProjectComment',
      _i7o84ukw.ProjectContribution => 'ProjectContribution',
      _i0kq18dw.ProjectLike => 'ProjectLike',
      _ipte9d19.ProjectStage => 'ProjectStage',
      _ig1dz44r.ProjectVacancy => 'ProjectVacancy',
      _ig68rw7y.RoadmapTask => 'RoadmapTask',
      _izwvxezl.SavedOpportunity => 'SavedOpportunity',
      _iovtxv26.StudentProfile => 'StudentProfile',
      _id6ff1sp.TrackingStatus => 'TrackingStatus',
      _ixmsapj4.VacancyStatus => 'VacancyStatus',
      _iakfndtv.ApplicationView => 'ApplicationView',
      _ijxqhved.CareerAssessment => 'CareerAssessment',
      _ilv7x5p9.CareerTrackInfo => 'CareerTrackInfo',
      _i2mq8mea.CategoryAssessment => 'CategoryAssessment',
      _i6k9xbru.ContributionView => 'ContributionView',
      _isx2v394.ContributorView => 'ContributorView',
      _ilysp8qi.CriterionView => 'CriterionView',
      _ifw7j3j6.FeedItem => 'FeedItem',
      _igi3ggh8.MatchResult => 'MatchResult',
      _i5kdbxnw.OpportunityView => 'OpportunityView',
      _isx5kdvo.PrepPlan => 'PrepPlan',
      _ids39x4u.ProfileView => 'ProfileView',
      _ilplxfsw.ProjectDetail => 'ProjectDetail',
      _ig3br35i.TeammateSuggestion => 'TeammateSuggestion',
      _ipjpqdff.VacancyView => 'VacancyView',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'campussphere.',
        '',
      );
    }

    switch (data) {
      case _i2bp8qun.ApplicationStatus():
        return 'ApplicationStatus';
      case _ie2in7tm.CampusException():
        return 'CampusException';
      case _iysys56i.CollaborationApplication():
        return 'CollaborationApplication';
      case _i2ue7zw9.EvidenceSource():
        return 'EvidenceSource';
      case _i8ku4jdr.Opportunity():
        return 'Opportunity';
      case _itdbh2xr.OpportunityType():
        return 'OpportunityType';
      case _injyp6g3.PreparationTask():
        return 'PreparationTask';
      case _ifiazq2p.Project():
        return 'Project';
      case _ifg9w1by.ProjectBookmark():
        return 'ProjectBookmark';
      case _ibr7hw6j.ProjectComment():
        return 'ProjectComment';
      case _i7o84ukw.ProjectContribution():
        return 'ProjectContribution';
      case _i0kq18dw.ProjectLike():
        return 'ProjectLike';
      case _ipte9d19.ProjectStage():
        return 'ProjectStage';
      case _ig1dz44r.ProjectVacancy():
        return 'ProjectVacancy';
      case _ig68rw7y.RoadmapTask():
        return 'RoadmapTask';
      case _izwvxezl.SavedOpportunity():
        return 'SavedOpportunity';
      case _iovtxv26.StudentProfile():
        return 'StudentProfile';
      case _id6ff1sp.TrackingStatus():
        return 'TrackingStatus';
      case _ixmsapj4.VacancyStatus():
        return 'VacancyStatus';
      case _iakfndtv.ApplicationView():
        return 'ApplicationView';
      case _ijxqhved.CareerAssessment():
        return 'CareerAssessment';
      case _ilv7x5p9.CareerTrackInfo():
        return 'CareerTrackInfo';
      case _i2mq8mea.CategoryAssessment():
        return 'CategoryAssessment';
      case _i6k9xbru.ContributionView():
        return 'ContributionView';
      case _isx2v394.ContributorView():
        return 'ContributorView';
      case _ilysp8qi.CriterionView():
        return 'CriterionView';
      case _ifw7j3j6.FeedItem():
        return 'FeedItem';
      case _igi3ggh8.MatchResult():
        return 'MatchResult';
      case _i5kdbxnw.OpportunityView():
        return 'OpportunityView';
      case _isx5kdvo.PrepPlan():
        return 'PrepPlan';
      case _ids39x4u.ProfileView():
        return 'ProfileView';
      case _ilplxfsw.ProjectDetail():
        return 'ProjectDetail';
      case _ig3br35i.TeammateSuggestion():
        return 'TeammateSuggestion';
      case _ipjpqdff.VacancyView():
        return 'VacancyView';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'ApplicationStatus') {
      return deserialize<_i2bp8qun.ApplicationStatus>(data['data']);
    }
    if (dataClassName == 'CampusException') {
      return deserialize<_ie2in7tm.CampusException>(data['data']);
    }
    if (dataClassName == 'CollaborationApplication') {
      return deserialize<_iysys56i.CollaborationApplication>(data['data']);
    }
    if (dataClassName == 'EvidenceSource') {
      return deserialize<_i2ue7zw9.EvidenceSource>(data['data']);
    }
    if (dataClassName == 'Opportunity') {
      return deserialize<_i8ku4jdr.Opportunity>(data['data']);
    }
    if (dataClassName == 'OpportunityType') {
      return deserialize<_itdbh2xr.OpportunityType>(data['data']);
    }
    if (dataClassName == 'PreparationTask') {
      return deserialize<_injyp6g3.PreparationTask>(data['data']);
    }
    if (dataClassName == 'Project') {
      return deserialize<_ifiazq2p.Project>(data['data']);
    }
    if (dataClassName == 'ProjectBookmark') {
      return deserialize<_ifg9w1by.ProjectBookmark>(data['data']);
    }
    if (dataClassName == 'ProjectComment') {
      return deserialize<_ibr7hw6j.ProjectComment>(data['data']);
    }
    if (dataClassName == 'ProjectContribution') {
      return deserialize<_i7o84ukw.ProjectContribution>(data['data']);
    }
    if (dataClassName == 'ProjectLike') {
      return deserialize<_i0kq18dw.ProjectLike>(data['data']);
    }
    if (dataClassName == 'ProjectStage') {
      return deserialize<_ipte9d19.ProjectStage>(data['data']);
    }
    if (dataClassName == 'ProjectVacancy') {
      return deserialize<_ig1dz44r.ProjectVacancy>(data['data']);
    }
    if (dataClassName == 'RoadmapTask') {
      return deserialize<_ig68rw7y.RoadmapTask>(data['data']);
    }
    if (dataClassName == 'SavedOpportunity') {
      return deserialize<_izwvxezl.SavedOpportunity>(data['data']);
    }
    if (dataClassName == 'StudentProfile') {
      return deserialize<_iovtxv26.StudentProfile>(data['data']);
    }
    if (dataClassName == 'TrackingStatus') {
      return deserialize<_id6ff1sp.TrackingStatus>(data['data']);
    }
    if (dataClassName == 'VacancyStatus') {
      return deserialize<_ixmsapj4.VacancyStatus>(data['data']);
    }
    if (dataClassName == 'ApplicationView') {
      return deserialize<_iakfndtv.ApplicationView>(data['data']);
    }
    if (dataClassName == 'CareerAssessment') {
      return deserialize<_ijxqhved.CareerAssessment>(data['data']);
    }
    if (dataClassName == 'CareerTrackInfo') {
      return deserialize<_ilv7x5p9.CareerTrackInfo>(data['data']);
    }
    if (dataClassName == 'CategoryAssessment') {
      return deserialize<_i2mq8mea.CategoryAssessment>(data['data']);
    }
    if (dataClassName == 'ContributionView') {
      return deserialize<_i6k9xbru.ContributionView>(data['data']);
    }
    if (dataClassName == 'ContributorView') {
      return deserialize<_isx2v394.ContributorView>(data['data']);
    }
    if (dataClassName == 'CriterionView') {
      return deserialize<_ilysp8qi.CriterionView>(data['data']);
    }
    if (dataClassName == 'FeedItem') {
      return deserialize<_ifw7j3j6.FeedItem>(data['data']);
    }
    if (dataClassName == 'MatchResult') {
      return deserialize<_igi3ggh8.MatchResult>(data['data']);
    }
    if (dataClassName == 'OpportunityView') {
      return deserialize<_i5kdbxnw.OpportunityView>(data['data']);
    }
    if (dataClassName == 'PrepPlan') {
      return deserialize<_isx5kdvo.PrepPlan>(data['data']);
    }
    if (dataClassName == 'ProfileView') {
      return deserialize<_ids39x4u.ProfileView>(data['data']);
    }
    if (dataClassName == 'ProjectDetail') {
      return deserialize<_ilplxfsw.ProjectDetail>(data['data']);
    }
    if (dataClassName == 'TeammateSuggestion') {
      return deserialize<_ig3br35i.TeammateSuggestion>(data['data']);
    }
    if (dataClassName == 'VacancyView') {
      return deserialize<_ipjpqdff.VacancyView>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      data['className'] = dataClassName.substring(19);
      return _iais.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      data['className'] = dataClassName.substring(20);
      return _iacs.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod.')) {
      data['className'] = dataClassName.substring(10);
      return _isp.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('campussphere', this);
    _iacs.Protocol().registerHostProtocol('campussphere', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _iysys56i.CollaborationApplication:
        return _iysys56i.CollaborationApplication.t;
      case _i8ku4jdr.Opportunity:
        return _i8ku4jdr.Opportunity.t;
      case _injyp6g3.PreparationTask:
        return _injyp6g3.PreparationTask.t;
      case _ifiazq2p.Project:
        return _ifiazq2p.Project.t;
      case _ifg9w1by.ProjectBookmark:
        return _ifg9w1by.ProjectBookmark.t;
      case _ibr7hw6j.ProjectComment:
        return _ibr7hw6j.ProjectComment.t;
      case _i7o84ukw.ProjectContribution:
        return _i7o84ukw.ProjectContribution.t;
      case _i0kq18dw.ProjectLike:
        return _i0kq18dw.ProjectLike.t;
      case _ig1dz44r.ProjectVacancy:
        return _ig1dz44r.ProjectVacancy.t;
      case _ig68rw7y.RoadmapTask:
        return _ig68rw7y.RoadmapTask.t;
      case _izwvxezl.SavedOpportunity:
        return _izwvxezl.SavedOpportunity.t;
      case _iovtxv26.StudentProfile:
        return _iovtxv26.StudentProfile.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  String getModuleName() => 'campussphere';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
